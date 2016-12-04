From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sun, 04 Dec 2016 11:13:34 +0000
Message-ID: <20859.c264697680@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-264697680
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the configureFlags accordingly, I have missed that previously. Also, I've enabled the following in my configuration.nix:
```
security = {
    # polkit
    polkit = {
      enable = true;
      extraConfig = ''
        /* Log authorization checks. */
        polkit.addRule(function(action, subject) {
          polkit.log("user " +  subject.user + " is attempting action " + action.id + " from PID " + subject.pid);
        });

        /* Allow any local user to do anything (dangerous!). */
        polkit.addRule(function(action, subject) {
          if (subject.local) return "yes";
        });
      '';
    };
  };
```
This is dangerous, since it allows any program to execute any actions, which is why it needs to be modified so that gopenvpn is allowed to execute openvpn process. Gopenvpn comes with the [gopenvpn-policy](https://github.com/proteansec/gopenvpn/blob/onlight/polkit/net.openvpn.gui.gopenvpn.policy)
```
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE policyconfig PUBLIC "-//freedesktop//DTD PolicyKit Policy Configuration 1.0//EN" "http://www.freedesktop.org/standards/PolicyKit/1.0/policyconfig.dtd">
<policyconfig>
        <vendor>OpenVPN</vendor>
        <vendor_url>https://community.openvpn.net/</vendor_url>

        <action id="net.openvpn.gui.gopenvpn">
                <description>Starts an OpenVPN session</description>
                <message>OpenVPN needs permission to start</message>
                <defaults>
                        <allow_any>no</allow_any>
                        <allow_inactive>no</allow_inactive>
                        <allow_active>auth_self_keep</allow_active>
                </defaults>
		<annotate key="org.freedesktop.policykit.exec.path">/usr/sbin/openvpn</annotate>
        </action>
</policyconfig>
```
Note that after making the above changes GopenVPN works as it should. Therefore, the only thing that remains to do is to actually limit the pkexec policy.

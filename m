From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sun, 04 Dec 2016 09:44:37 +0000
Message-ID: <20859.c264693932@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-264693932
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used execsnoop to snoop on execute events and when connecting to a VPN profile with gopenvpn, I get the following event:

```
/var/setuid-wrappers/pkexec/bin/pkexec /nix/store/1vzrl6mhp0vv2pr6aplh2y3cg1paglrx-openvpn-2.3.12/bin/openvpn --cd /etc/openvpn --daemon --script-security 2 --management-query-passwords --management-hold --management 127.0.0.1 33218 --config /etc/openvpn/test.ovpn --writepid /var/run/gopenvpn.test.pid
```

However, the _/var/setuid-wrappers/pkexec/bin/pkexec_ path is not there, but the actual path is **/var/setuid-wrappers/pkexec**. However even if I manually execute the command (without the _/bin/pkexex_ suffix), I still get that I'm not authorized

```
# /var/setuid-wrappers/pkexec /nix/store/1vzrl6mhp0vv2pr6aplh2y3cg1paglrx-openvpn-2.3.12/bin/openvpn --cd /etc/openvpn --daemon --script-security 2 --management-query-passwords --management-hold --management 127.0.0.1 33218 --config /etc/openvpn/user.ovpn --writepid /var/run/gopenvpn.user.pid

==== AUTHENTICATING FOR org.freedesktop.policykit.exec ===
Authentication is needed to run `/nix/store/1vzrl6mhp0vv2pr6aplh2y3cg1paglrx-openvpn-2.3.12/bin/openvpn' as the super user
Multiple identities can be used for authentication:
 1.  System administrator (root)
 2.  user
Choose identity to authenticate as (1-2): 1
Password: 
polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
==== AUTHENTICATION FAILED ===
Error executing command as another user: Not authorized

This incident has been reported.
```

Note that the **polkitd** is running, but was started with _--no-debug_, which is why I killed it and run it in debug mode as follows. Note that afterwards I used **pkexec gvim** to try to start a simple gvim instead of gopenvpn (for testing purposes). However I got the same response about not being authorized as can be seen in the output below.

```
# su -s /bin/sh polkituser
# /nix/store/7s8axjp1p0wyy3zm1va03i92ahdhhgw9-polkit-0.113/lib/polkit-1/polkitd
Successfully changed to user polkituser
10:39:14.244: Loading rules from directory /etc/polkit-1/rules.d
10:39:14.244: Loading rules from directory /var/run/current-system/sw/share/polkit-1/rules.d
10:39:14.244: Finished loading, compiling and executing 1 rules
Entering main event loop
Connected to the system bus
10:39:14.245: Acquired the name org.freedesktop.PolicyKit1 on the system bus
** (polkitd:20281): WARNING **: Unknown PolkitImplicitAuthorization string 'auth_self_keep_session'
** (polkitd:20281): WARNING **: Error parsing file with URI 'file:///var/run/current-system/sw/share/polkit-1/actions/net.connman.vpn.policy': 16: parse error: parsing aborted
10:39:26.865: Registered Authentication Agent for unix-process:2042:65307574 (system bus name :1.645 [pkexec gvim], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
10:39:32.778: Operator of unix-process:2042:65307574 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:2042:65307574 [zsh] (owned by unix-user:user)
10:39:32.781: Unregistered Authentication Agent for unix-process:2042:65307574 (system bus name :1.645, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
```

I think there are two things we need to solve:

1. Determine why the path to pkexec is not entirely correct.
2. Determine why I'm not authorized to perform any pkexec commands.

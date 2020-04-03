From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 03 Apr 2020 13:15:20 +0000
Message-ID: <82920.c608426733@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-608426733
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works great.
I got basic authentication working as well.

the relevant configuration in addition to default config:
```
  services.jitsi-meet.config.hosts.anonymousdomain = "guests.${hostName}";
  # not sure if this is required
  services.jitsi-meet.config.enableUserRolesBasedOnToken = true;

  services.jitsi-meet.jicofo.config = {
    "org.jitsi.jicofo.auth.URL" = "XMPP:${hostName}";
  };

  services.prosody.virtualHosts.${hostName} = {
    enabled = true;
    domain = hostName;
    extraConfig = ''
      authentication = "internal_plain"
      c2s_require_encryption = false
      admins = { "focus@auth.${hostName}" }
      Component "conference.${hostName}" "muc"
        storage = "memory"
      Component "jitsi-videobridge.${hostName}"
        component_secret = os.getenv("VIDEOBRIDGE_COMPONENT_SECRET")
    '';
  };

  services.prosody.virtualHosts."guests.${hostName}" = {
    enabled = true;
    domain = "guests.${hostName}";
    extraConfig = ''
      authentication = "anonymous"
      c2s_require_encryption = false
    '';
  };
```

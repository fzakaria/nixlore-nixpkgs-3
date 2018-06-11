From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix autostart service
Date: Mon, 11 Jun 2018 17:35:49 +0000
Message-ID: <41841.c396323802@nixpkgs.nixlore.dev>
In-Reply-To: <41841@nixpkgs.nixlore.dev>
References: <41841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41841#issuecomment-396323802
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `samba.target`, which starts these services, already starts after `network.target`:

```
  systemd = {
          targets.samba = {
            description = "Samba Server";
            requires = [ "samba-setup.service" ];
            after = [ "samba-setup.service" "network.target" ];
            wantedBy = [ "multi-user.target" ];
};
```
I don't understand how repeating this in the individual services makes a difference.

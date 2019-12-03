From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlugins not working
Date: Tue, 03 Dec 2019 21:54:26 +0000
Message-ID: <74937.c561374228@nixpkgs.nixlore.dev>
In-Reply-To: <74937@nixpkgs.nixlore.dev>
References: <74937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74937#issuecomment-561374228
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vdot0x23 It remains undocumented, but I believe you're supposed to do
```
environment.systemPackages = [
  (kodiPlugins.kodiWithPlugins (pkgs: with pkgs; [
      kodiPlugins.osmc-skin
  ]))
];
```

and activate them manually in the ui.

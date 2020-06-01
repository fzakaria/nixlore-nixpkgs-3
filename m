From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Mon, 01 Jun 2020 21:38:39 +0000
Message-ID: <80956.c637125448@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-637125448
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help. Sorry I'm a little dense here and I realize this isn't a support forum, if there is somewhere better to ask this question I'd be glad to take it elsewhere.

I can't seem to get it to work as an overlay. I put dhess' code in `~/.config/nix/overlays/awscli/default.nix`

and have this in my `~/.config/nix/default.nix`: 
```
self: super: {
  awscli = super.callPackage ./awscli { };
}
```

but when I `home-manager build` I get:

```
error: infinite recursion encountered, at undefined position
error: infinite recursion encountered, at undefined position
```

I'm sure I don't really understand how overlays work.

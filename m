From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp plugin "resynthesizer2" is not actually installed
Date: Fri, 03 May 2019 20:08:09 +0000
Message-ID: <60834.c489224138@nixpkgs.nixlore.dev>
In-Reply-To: <60834@nixpkgs.nixlore.dev>
References: <60834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60834#issuecomment-489224138
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to make the plugins available to GIMP, not install it locally. The following should work:

```nix
(gimp-with-plugins.override { plugins = [ gimpPlugins.resynthesizer2 ]; })
```

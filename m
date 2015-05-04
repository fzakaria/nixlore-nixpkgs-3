From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Mon, 04 May 2015 18:28:32 +0000
Message-ID: <7669.c98805298@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98805298
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, I think something has changed in `curl` such that `nix-prefetch-url` stops working: it does a curl call like

```
curl https://nixos.org/releases/nixos/unstable/nixos-15.05pre61665.4c01e6d/nixexprs.tar.xz -o /tmp/nixexprs.tar.xz --fail --location --max-redirs 20 --disable-epsv --cookie-jar /tmp/nix-prefetch-url.1C6gc3/cookies --remote-time --time-cond /nix/var/nix/channel-cache//1m9hxhkqprm4jy5la9jgxy59hgxx42lr8lypn1gqp4iaicqlqhzz.stamp
```

and assumes that if curl didn't create `/tmp/nixexprs.tar.xz`, then the file hasn't been changed on the server. But apparently new versions of curl always create the output file (which is now zero bytes, which causes the error from 'xz').

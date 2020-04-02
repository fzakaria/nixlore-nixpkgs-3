From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Thu, 02 Apr 2020 10:16:43 +0000
Message-ID: <84008.rc402204353@nixpkgs.nixlore.dev>
In-Reply-To: <84008.rc402181592@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev> <84008.rc402181592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#discussion_r402204353
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -7,6 +7,8 @@
>  , emacs
>  , ruby
>  , which, dtach, openssl, bash, gdb, man
> +, withDocs ? true

You basically add:

```
outputs = [ "out" "doc" ];
```

Than it should move "$out/usr/share/doc" to "$doc" instead of "$out".
Having multiple outputs is a feature of nixpkgs and described in the nixpkgs manual here: https://nixos.org/nixpkgs/manual/#chap-multiple-output

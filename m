From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Tue, 26 Mar 2019 01:56:54 +0000
Message-ID: <57611.rc268918281@nixpkgs.nixlore.dev>
In-Reply-To: <57611.rc268843122@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.rc268843122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268918281
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +     target are used, the package set forms a directly acyclic graph. This
> +     means that all cycles that exist are confirmed to one stage. This means
> +     they are a lot smaller, so easier to follow in the code or a backtrace. It
> +     also means they are present in native and cross builds alike, and so more
> +     likely to be caught by CI and other users.
> +    </para>
> +    <para>
> +     Thirdly, it is because everything target-mentioning only exists to

That's a good point. I think part of the answer is `targetPlatform` is less bad than `targetPackages`. I'll merge this now to unblock other stuff, but get back to fixing that wording later.

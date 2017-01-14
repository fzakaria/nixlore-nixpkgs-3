From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 23:42:07 +0000
Message-ID: <21243.rc96126825@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96123762@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96123762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96126825
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +to the final package set. You should use this set to inherit all the
> +dependencies needed by your package expression.</para>
> +
> +<para>The second argument, usualy named <varname>super</varname>,
> +corresponds to the result of the evaluation of the previous stages of
> +Nixpkgs, it does not contain any of the packages added by the current
> +overlay nor any of the following overlays.  This set is used in to override
> +existing packages, either by changing their dependencies or their

I guess we can omit this part, as we can always add a new attribute name to get any `super` value into `self`.  So I think I will only keep the `recipes` part of this sentence and remove the `dependency` part.

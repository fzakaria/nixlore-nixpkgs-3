From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Fri, 22 May 2020 02:20:44 +0000
Message-ID: <85827.rc429009329@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r429009329
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholved/mk-resholved-derivation.nix b/pkgs/development/misc/resholved/mk-resholved-derivation.nix
> @@ -0,0 +1,23 @@
> [...]
> +let
> +  inherit stdenv;
> +  self = (stdenv.mkDerivation ((removeAttrs attrs [ "script" "inputs" "allow" ])
> +    // {
> +      inherit pname version src;
> +      buildInputs = [ resholved ];
> +      # tentatively disabled because gc probably knows things I don't :)
> +      # propagatedBuildInputs = inputs;

I've tentatively disabled this after graham commented on IRC:

> gchristensen | hmm yeah I'm not sure why this is a thing:       propagatedBuildInputs = inputs;

I think he's right (and this is vestigial) but I wanted to comment on it here until this is reviewed since this is something I wasn't sure how to handle in the first place.

---
Since the first working draft, resholved has followed source statements and resolved them along with the parent script. This behavior is important--it helps resholved weed functions from sourced libraries out of the list of commands it needs to resolve. The naive first version needed to propagate inputs to ensure they were available while resolving a consumer.

A later update added the tail "directive" comments that encode this resolve-time state for later reference, making it no longer necessary to propagate the inputs in order to resolve shell libraries.

---

While reasoning through this, I realized there's a related question about how to square shell norms and conventions with Nix's. Some executables used in shell scripts/libraries are mere implementation details that a consumer shouldn't rely on (not propagated)--but sometimes they are integral and I'm a little less certain about whether they should come along?

Take, for example, a fairly popular bash dotfile manager like homeschick. It's a fairly thin wrapper around git that relies on the user also running plain git commands.

- If someone made a Nix package for homeshick, should it propagate git?
- If so, and if buildResholvedPackage had homeshick as an input for another script with a mix of homeschick and git commands, should it complain if git isn't specified as an input, or should it be picking up the propagated dependency?

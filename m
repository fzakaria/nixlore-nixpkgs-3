From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate man and info to propagated-build-inputs
Date: Tue, 07 Aug 2018 15:07:27 +0000
Message-ID: <44516.c411090302@nixpkgs.nixlore.dev>
In-Reply-To: <44516@nixpkgs.nixlore.dev>
References: <44516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-411090302
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if it's not, then I feel like `propagated-user-env-packages` makes more sense there semantically 

I agree, I also thought `propagated-user-env-packages` would work. But I guess it's only looked in the main output and not in `man` or the others.

> In a post-strictDeps world, it would actually make sense to make propagatedBuildInputsdo that, but there's nothing wrong with the symlink thing so let's just do that.

Why? propagatedBuildInputs are only intended for building stuff that depends on the package. In multiple-outputs packages they aren't even visible at runtime, because the `propagated-build-inputs` file only exists in the `dev` output. Of course this strictDeps thing will never, ever be going to happen for native compilation so it's a moot point, but anyway...

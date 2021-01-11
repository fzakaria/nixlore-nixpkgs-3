From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Mon, 11 Jan 2021 19:53:01 +0000
Message-ID: <65303.c758185056@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-758185056
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s not about the final executable being “pure”. It’s about creating a situation where your process is gonna start failing when you update your toolchain to a version where a breaking change was made to an unstable feature, and normalizing other projects doing the same.

I think that this statement, while true, is missing the fact that nixpkgs is not a “normal” package repository: we statically know with which version of `rustc` the packages are built, and people overriding it already know what they are doing. As such, normal users cannot have such breakage happen regardless of whether new versions of rustc break formerly-valid tests without us knowing about it (via hydra failing CI for these packages).

This being said, I would love for RUSTC_BOOTSTRAP to not have to be used. However, disabling tests altogether is, for the nixpkgs project itself, a bigger issue than using RUSTC_BOOTSTRAP, due to its aforementioned particularity, as we have a choice between something we know builds and works, and something we know builds and can only hope works.

I think the case presented in this PR is a great one, and I would love for us to be able to get rid of RUSTC_BOOTSTRAP (eg. by patching all upstream software so it no longer requires nightly, or for cases where it's needed only for tests by introducing a feature flag for nightly-requiring tests), but it is going to be a lot more work.

**As such, in the current state of things, I think the best we can do would be to add comments around uses of RUSTC_BOOTSTRAP that explicitly state that no other project should use it. And then, as upstream projects become more compatible with stable Rust, to slowly remove these points of use.**

Another solution would be to package one instance of Rust nightly, but this has already been decided against due to the update churn it implies. I'm not sure whether this issue gives enough new information to relitigate this previous choice (by eg. keeping a less-regularly updated nightly), but if people think this should happen I think it'd deserve some discussion on the Discourse first and then either in an issue or in a PR that'd implement such an addition.

Anyway, seeing as this PR cannot be landed as is (because the problem it tackles has already been solved in #70259), I am going to close it so it reduces our unactionable PR backlog. Sorry about it, and hope the suggested alternative roads will inspire some contributions! And thank you everyone for the feedback :)

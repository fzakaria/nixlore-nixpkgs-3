From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 22:05:07 +0000
Message-ID: <30434.c337387573@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337387573
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. We can try but this requires further crawling in Bazel's build system (eeeew) which is responsible for picking host's libraries -- and for a little gain, because when this is upstream you'd always get Bazel from Hydra;
2. I'd like to make this work on Darwin to avoid regression but I don't have a machine available to check. The only thing I can do is merge this and build-fix-build on Hydra. Bazel should work on Darwin I think (after all it's not like they cross-compile TensorFlow from Linux so it means its build system is working);
3. Not sure but may be fixed with the new patch above;
4. We can't do this because TensorFlow doesn't support any kind of fallback -- i.e. if you enable AVX and then run it on a machine without AVX it'd just crash.

From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android tools from source (adb, SDK, Android Studio, etc.)
Date: Tue, 03 Nov 2020 06:16:39 +0000
Message-ID: <75603.c720926526@nixpkgs.nixlore.dev>
In-Reply-To: <75603@nixpkgs.nixlore.dev>
References: <75603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75603#issuecomment-720926526
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh So the cause of the `soong` failure is that it walks the entire android source tree and tries to resolve all the build references in the blueprint files before building anything. However, I recently found that soong has an `ALLOW_MISSING_DEPENDENCIES` environment variable, which does seem to ignore some missing dependencies.  I've tried using this environment variable and adding only the repos based on the error messages I get while building `adb`/`fastboot`. Even with this, I still get a number of `depends on undefined module` errors that refer to modules that seem entirely unrelated to `adb`/`fastboot`.  It might be possible to resolve these issues with additional work...

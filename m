From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with deps in build-bazel-package
Date: Thu, 28 May 2020 22:13:53 +0000
Message-ID: <87922.c635636225@nixpkgs.nixlore.dev>
In-Reply-To: <87922@nixpkgs.nixlore.dev>
References: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-635636225
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It very well might be, given a handful of inputs. [Here](https://github.com/NixOS/nixpkgs/blob/69232bc088d517abd1a7d49b7dbbafc04b783c6a/pkgs/development/python-modules/tensorflow/2/default.nix#L295) is what the TensorFlow derivation does for cuda vs. CPU builds. If you were to keep adding boolean cases you end up with `2^n` hashes to account for, where `n` is the number of inputs. I obviously don't know much about what Bazel projects look like, but this number grows quickly. This is at least something to keep in mind, since this change would increase the granularity of the fetch phase.

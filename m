From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 22:23:59 +0000
Message-ID: <75592.c565631405@nixpkgs.nixlore.dev>
In-Reply-To: <75592@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#issuecomment-565631405
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that the following is an issue with which we should concern ourselves right now, but to be kept in mind for the eventual rewrite.

Writing a temporary file is costly. It could result in failing builds if the `$NIX_BUILD_TOP` directory ends up in a `tmpfs`, and memory is in contention. A future approach would better be served if it could avoid copying the files and rather directly compressing / streaming in place.

For the second part (streaming into the final image), it would need metadata written in $out (so $out would not be directly an image file) that tells the image builder what is the size of the image. For the first part, (compression) I guess it depends on what compresses the image file. Are there ways that it can be done in-place? Though, if it's writing in a `$out` directory, rather than a `$out` file, the temp file could be in `$out` and removed as needed if this is a concern.

A final strategy for the future could be to merge multiple snippets into one big honking derivation that does all the work. The main drawback would be that the derivation is less flexible, and takes more time to build. A well architected solution could possibly do this with an option.

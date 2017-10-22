From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.2.0 -> 3.3.0
Date: Sun, 22 Oct 2017 12:31:05 +0000
Message-ID: <30646.c338473834@nixpkgs.nixlore.dev>
In-Reply-To: <30646@nixpkgs.nixlore.dev>
References: <30646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30646#issuecomment-338473834
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the issue that we're running into: https://github.com/opencv/opencv_contrib/issues/823

I tried the last suggestion in that issue which is to [patch caffe](https://github.com/BVLC/caffe/pull/5624) to rename libproto.a -> libcaffeproto.a. Unfortunately that didn't help.

So for now I disabled the troublesome `dnn_modern` contrib module.

I will squash [all commits](https://github.com/NixOS/nixpkgs/compare/master...LumiGuide:opencv-3.3.0-protobuf-fix-2) into a single commit and do a force push.

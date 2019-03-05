From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Tue, 05 Mar 2019 01:04:40 +0000
Message-ID: <56826.c469491966@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-469491966
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages.face_recognition` [fails on some (Hydra) builders](https://hydra.nixos.org/build/89533530) as it uses dlib with AVX instructions.

There's a fix for master in #56786, as soon as this is merged to master, I'd backport the relevant stuff to `release-19.03`.

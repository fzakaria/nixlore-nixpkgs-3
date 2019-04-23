From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Tue, 23 Apr 2019 13:59:42 +0000
Message-ID: <59901.c485814925@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-485814925
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These routines use `norm`, `dot`, and `cross`. That looks very similar to the previous problem with numpy/openblas (the openblas error appeared in combination with `dot`). Can you please open an issue upstream with openblas? Maybe we can get an upstream patch for the problem.

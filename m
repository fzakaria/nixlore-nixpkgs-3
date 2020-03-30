From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 20:05:54 +0000
Message-ID: <83793.c606217173@nixpkgs.nixlore.dev>
In-Reply-To: <83793@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#issuecomment-606217173
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I am not sure that is a new problem: if you depend on an exe that link openssl, you shouldn't be getting that package's `dev` output anyways. If you really do depend on two libraries that use two different versions, that is already a potential problem---and a fundamental static linking headache all things Nixpkgs aside.

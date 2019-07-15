From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: pthread/spawn.h gives unknown type name 'qos_class_t'
Date: Mon, 15 Jul 2019 08:30:12 +0000
Message-ID: <62555.c511315207@nixpkgs.nixlore.dev>
In-Reply-To: <62555@nixpkgs.nixlore.dev>
References: <62555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62555#issuecomment-511315207
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds very strange; I just tested myself and `clang -E pthread/spawn.h` with the appropriate system directories set up does declare `qos_class_t` prior to any uses of it. All I can figure out is that (prior to including the headers) defining `_ANSI_SOURCE` or `_POSIX_C_SOURCE` (or defining `_XOPEN_SOURCE` with a value of `500L` or greater) could cause this behavior, except I see no reason why any of these would be defined.

From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Thu, 23 Apr 2015 23:12:08 +0000
Message-ID: <7501.c95744395@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-95744395
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar I think we shouldn't delete `rustcMaster`, as it will be required for people who want to test the `master` release channel (also, at the moment some packages still depend on `rustcMaster`: `racerRust` and `cargo`, and I'm not sure if they will support the stable channel before 1.0 is released).

Regarding making this cleaner, I opened rust-lang/cargo#1334 a few months ago, but it was closed and I was told to simply rely on `cargo fetch`...

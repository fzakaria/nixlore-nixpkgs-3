From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 10:08:11 +0000
Message-ID: <48450.c429786444@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429786444
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to be able to select the specific matching version (`protobuf3_5`, `protobuf3_6`, etc) from `generic-v3.nix` so I can't use a hardcoded attribute path for the native package. I changed it to a function that takes `buildProtobuf` and `stdenv` as parameters, and then passes in a native version for the `buildProtobuf` only for a cross-compile. This de-crufts the rest of the files.

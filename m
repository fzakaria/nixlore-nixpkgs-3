From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.2.0 -> 3.3.0
Date: Sat, 21 Oct 2017 22:38:10 +0000
Message-ID: <30646.c338437144@nixpkgs.nixlore.dev>
In-Reply-To: <30646@nixpkgs.nixlore.dev>
References: <30646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30646#issuecomment-338437144
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I have a hunch that we can avoid the built-in protobuf if we configure opencv to statically link against `${pkgs.protobuf3_1}/lib/libprotobuf.a`. My hunch is based on the same resolution of https://github.com/BVLC/caffe/issues/1917 where they have the same issue.

I didn't know how to do that though so I went with the easier option of using the built-in protobuf.

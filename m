From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Tue, 16 Oct 2018 18:39:09 +0000
Message-ID: <48521.c430350481@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-430350481
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure is likely due to the case-insensitive filesystem clashing with the bazel `BUILD` file.

I was able to get it to build by adding

```
preConfigure = lib.optional stdenv.isDarwin ''
  rm BUILD
'';
```

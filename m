From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel: wrap to keep java available at runtime
Date: Thu, 02 Mar 2017 01:20:09 +0000
Message-ID: <23288.c283525861@nixpkgs.nixlore.dev>
In-Reply-To: <23288@nixpkgs.nixlore.dev>
References: <23288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23288#issuecomment-283525861
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel keeps an entire *copy* of gcc in its archive. Also of javac. It's necessary for any packaging solution to ensure that these copies will work as expected, which means making sure the paths they hardcode to their dependencies are the same at run time as they were at build time.

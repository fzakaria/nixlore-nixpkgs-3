From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Wed, 02 Oct 2019 14:17:34 +0000
Message-ID: <70219.c537513801@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-537513801
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, bazel tries to be smart and fetch stuff you don’t have in your environment, but on NixOS that just doesn’t work (those binary executables can’t be run). We can’t really do anything about it, it’s a broken assumption on bazel’s side.

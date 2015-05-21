From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Mesos Library environment variable
Date: Thu, 21 May 2015 09:57:04 +0000
Message-ID: <7853.c104208875@nixpkgs.nixlore.dev>
In-Reply-To: <7853@nixpkgs.nixlore.dev>
References: <7853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7853#issuecomment-104208875
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga Yes, the Travis error is unrelated. The error comes from the Mesos package. See https://github.com/NixOS/nixpkgs/pull/7722. The problem is that `mvn` is trying to create it's repo in the home directory of the user Travis is running as rather than the build directory. I suspect Travis is forking between build phases, hence losing previously set environment variables. This error only affects Travis. The Mesos package builds fine outside Travis.

To make it build successfully, we will have to override the `buildPhase` to make sure maven's repo is defined in the same phase it's run. If someone don't beat me to it, I will do this once I get some free time to test it.

This commit is not related to this Travis error in any way. It's only updating a deprecated environment variable.

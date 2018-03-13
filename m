From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 07:19:55 +0000
Message-ID: <36842.c372569842@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-372569842
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa sure, that's easy. 

A marginally more interesting question is how to make sure the program doesn't have a behaviour where it waits for an event to react without needing either input or output, a test like the current ones will just hang.

On the other hand, there are also commands that will exit with 127 when passed `--help`, so my current PR is a PoC for easily creating cheap tests according to human judgement, not for writing a test that Must Always Pass For Every Package.

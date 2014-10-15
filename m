From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstash service: make log verbosity configurable.
Date: Wed, 15 Oct 2014 19:38:36 +0000
Message-ID: <4506.c59263132@nixpkgs.nixlore.dev>
In-Reply-To: <4506@nixpkgs.nixlore.dev>
References: <4506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4506#issuecomment-59263132
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan-gs Thanks for taking a look :).

Being able to set the logging verbosity is pretty important with logstash; the default  "warn" level writes out a line per each incoming log line, which in our use of logstash in production ends up slamming `journald` pretty hard (100% util of one of our CPU cores), and obscures important error messages like when elastic search is unreachable.

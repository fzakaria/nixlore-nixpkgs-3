From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest.gocd-{agent,server}: port to python
Date: Mon, 02 Dec 2019 22:16:22 +0000
Message-ID: <74082.c560730303@nixpkgs.nixlore.dev>
In-Reply-To: <74082@nixpkgs.nixlore.dev>
References: <74082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74082#issuecomment-560730303
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look. Turns out, the slightly weird hostnames `gocd_server` and `gocd_agent` were changed to `gocdserver` and `gocdagent` inside java, which failed name resolution, causing the tests to fail.

@GrahamcOfBorg test gocd-agent gocd-server

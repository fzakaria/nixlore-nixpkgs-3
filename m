From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Fri, 22 Feb 2019 20:48:17 +0000
Message-ID: <49802.c466542139@nixpkgs.nixlore.dev>
In-Reply-To: <49802@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#issuecomment-466542139
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not allow me to run the same exporter 3 times or as many times as I want?

This is an issue that affects variety of services in NixOS, and probably not one we should try to solve in this PR.  The existing pattern of `services.<thing>.enable` doesn't lend itself well to supporting multiple instances of a given service, and I'm not sure what the best approach is to improve upon it.

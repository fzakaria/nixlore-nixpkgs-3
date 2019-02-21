From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Thu, 21 Feb 2019 18:53:14 +0000
Message-ID: <49802.c466120810@nixpkgs.nixlore.dev>
In-Reply-To: <49802@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#issuecomment-466120810
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 I may have missunderstod how the exporters work but let me try and explain my point better with my understanding.

As such exporters are http servers that will get called by the prometheus server at an interval. My understanding is that there is no problem with two prometheus servers calling the same exporter at different intervals. i.e. they don't disturb each other and state is not reset on a scrape. If this is correct running the same exporter twice is just a waste of CPU and RAM since just one can be scraped from multiple servers and having multiple services that allow you to run the same exporter twice signals that you need to run them twice if running both prometheus 1 & 2.

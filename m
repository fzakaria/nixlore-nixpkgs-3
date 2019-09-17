From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datadog-agent: 6.11.2 -> 6.14.0
Date: Tue, 17 Sep 2019 18:21:47 +0000
Message-ID: <68933.c532341690@nixpkgs.nixlore.dev>
In-Reply-To: <68933@nixpkgs.nixlore.dev>
References: <68933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68933#issuecomment-532341690
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I'll ask to hold off on merging this for the moment. After some more testing on a local deployment, it seems the trace agent stopped working.~

I take it back. I was seeing an additional integration error message in datadog but that's due to the default `conf.d` files we copy over that, as default, trigger an error and don't do anything else really. I validated that process monitoring and trace logs still work normally. I'll have a follow up patch outside of this PR that cleans those out as we really don't need to include a windows process check.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 10:47:29 +0000
Message-ID: <39336.c383533412@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383533412
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recently filed facebook/osquery#4267 adding support for NixOS to tools/get_platform.py, mainly for building osquery outside the sandbox (as /etc/os-release shouldn't be accessible from the sandbox anyways), but this might help upstreaming some other patches as well, and also get some insight in the "quite odd dependency management" mentioned there - for example, we use sqlite from nixpkgs instead of the one from third-party.

Awesome! I've just seen the ticket regarding compilation errors on NixOS, but I've obviously missed that. This looks indeed like a much better solution, I'll give it a try!

> Ahh, how did I not think of creating that directory, it works indeed. But that error was rather confusing for such a basic problem.

You're absolutely right! I stumbled about this as well :-)

> Now that I can verify it working, I'm going to suggest this patch which removes unnecessary dependencies:

Thanks! I didn't like the AWS override hack either, so I'll try it out :-)

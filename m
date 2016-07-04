From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: remove extraneous output from JSON
Date: Mon, 04 Jul 2016 18:36:09 +0000
Message-ID: <16701.c230339633@nixpkgs.nixlore.dev>
In-Reply-To: <16701@nixpkgs.nixlore.dev>
References: <16701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16701#issuecomment-230339633
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman Thanks for reporting the bug and all the work you put into identifying and fixing it!

However, @bjornfor's solution is objectively better because there is no reason to be printing those directory names to the standard error pipe.  Part of the [Unix philosophy](http://www.catb.org/esr/writings/taoup/html/ch01s06.html) is the Rule of Silence: "When a program has nothing surprising to say, it should say nothing."  It was pretty clear what the right solution was and I think it's OK that he just went ahead and did it.  Piping to `/dev/null` is standard practice, and was already done in other places in this script.

What exactly is demotivating for you?  Are you sad that you didn't get your name included as a committer/author in this repository?

Actually, I think you should look at this more positively.  You reported a bug, and within an hour, one of the (probably unpaid) maintainers of this project took a look at it and fixed it.  That's a sign that nixpkgs is a well-run project, and they care about the issues that you report.  :heart:

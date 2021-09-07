From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE / KOrganizer Dependencies Missing
Date: Tue, 07 Sep 2021 19:49:03 +0000
Message-ID: <38887.c914579667@nixpkgs.nixlore.dev>
In-Reply-To: <38887@nixpkgs.nixlore.dev>
References: <38887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38887#issuecomment-914579667
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue. After having spend a bit too much time, I was able to isolate the issue.

(if this help someone: setting ``QT_LOGGING_RULES=org.kde.pim.akonadicore=true`` logged many useful information)

The issue is that kontact wasn't able to find the serializer for the agenda (in my case, todo element), more exactly it was missing the serializer for ``application/x-vnd.akonadi.calendar.todo``. This serializer seems to be present in ``akonadi-calendar``, so I added it to the system package (like the @Mic92 change), and it worked. It should be missing as a build input somewhere.

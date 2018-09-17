From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Mon, 17 Sep 2018 07:16:40 +0000
Message-ID: <46607.c421911593@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421911593
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about it yesterday, and I found one use case where fixing the uid/gid could be beneficial.
Let's say you have a server running Nixos and a separate storage disk, where you store multiple files. Now, you are using an application that writes thousand of files under id, let's say 155. If you reinstall your server, it'll recreate the user for the application, but perhaps with a different uid. Now you have the same application, same user that cannot do anything on the storage disk, as all the files are owned by uid 155 that may not even exists on the server.

Predefined uid prevents this situation. Nothing that a good `find` can fix, but still.

You know what ? Merge this. I'll find the answers of my questions and will stop bothering you guys with that. After all, I'm the one having questions 😄

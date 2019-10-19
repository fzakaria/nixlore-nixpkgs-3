From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Sat, 19 Oct 2019 22:19:26 +0000
Message-ID: <71390.c544201917@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-544201917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gsettings override only acts as a default right? It doesn't override anything if the option is set in the users database?

Yup. And worst of all, GSettings list do not have merging semantics like Nix modules have, so if we wanted to add another experimental feature, we would need to remember to do it all in single place.

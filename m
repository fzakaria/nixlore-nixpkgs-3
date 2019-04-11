From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Thu, 11 Apr 2019 19:19:38 +0000
Message-ID: <59293.c482270242@nixpkgs.nixlore.dev>
In-Reply-To: <59293@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#issuecomment-482270242
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS distribution it is more logical to name things not in terms of qbittorrent, but in terms of user perspective who installs the software.
Seems like no shorter than:
`searchTrackersForTorrentsSupport`
maybe
`trackersSearchSupport`
`searchContentOnStackersSupport`

BTW, if you after adding python - just add wrapper.

If you want to have switch for these search on trackers - it seems reasonable only if that support can be disabled at build-time through build keys. So I would say - if you don't need it - don't bother, there is no reason to add and support a feature if it had no user with a reason asking for it.

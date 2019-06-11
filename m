From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Write a guide for debugging (not even WIP)
Date: Tue, 11 Jun 2019 01:45:53 +0000
Message-ID: <62913.c500654108@nixpkgs.nixlore.dev>
In-Reply-To: <62913@nixpkgs.nixlore.dev>
References: <62913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62913#issuecomment-500654108
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_SHOW_STATS_PATH=stats.json` will also make recent versions of nix to print those stats to a file, rather then stderr
then you can `jq < stats.json '"heap size: \(.gc.heapSize / 1024/1024/1024), total bytes: \(.gc.totalBytes / 1024/1024/1024), cputime: \(.cpuTime)"' -r` to pretty-print it like:
`heap size: 16.133785247802734, total bytes: 38.90941274166107, cputime: 199.245`

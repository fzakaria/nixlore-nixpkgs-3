From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Mon, 31 Jul 2017 09:15:23 +0000
Message-ID: <27704.c319012831@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-319012831
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I forgot I removed the `default = "nginx";` when I made the nginx option null by default.

I'll try to see whether I can make nginx the default for `webServerUser` *only in case* the nginx option is not null somehow, and see whether I can improve the error to something better than `webServerUser` is unknown.

Also, while “Name of the owner of the ${phpSocket} fastcgi socket for piwik.” is technically correct in the unix permission sense, I see now this could be interpreted in the way that the piwik user should own it, because it's the creator. It would probably better be stated as “Name of the web server user that forwards requests to the ${phpSocket} fastcgi socket for piwik. The user is granted access on ${phpSocket}.“ or something like that. Do you think that would clear things up?

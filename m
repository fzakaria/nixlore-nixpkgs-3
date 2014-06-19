From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nagios module update
Date: Thu, 19 Jun 2014 08:04:26 +0000
Message-ID: <3010.c46533754@nixpkgs.nixlore.dev>
In-Reply-To: <3010@nixpkgs.nixlore.dev>
References: <3010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3010#issuecomment-46533754
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be of some interest: https://github.com/lethalman/nixpkgs/commit/1063219accd36c925296304df498cedc71ed73e6
I'm interested in these changes in particular:
- It exposes mainConfigFile and cgiConfigFile, so that it's easy to e.g. use nginx instead of apache
- Nagios plugins 2
- Use /var/lib/nagios otherwise it scatters files in several places

Note I've removed the httpd virtualhost, don't care about this change.
Also I suggest to use nagios4 as package. It's not an heavy build and not so problematic to keep it in the repository.

Example usage with nginx, making use of mainConfigFile and cgiConfigFile: https://gist.github.com/lethalman/1b803c6e249b50f63eab

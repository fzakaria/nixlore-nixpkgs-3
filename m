From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Fri, 12 Oct 2018 08:29:46 +0000
Message-ID: <48140.r164138135@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#pullrequestreview-164138135
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier your additions clean up my TODOs, which is good, but I think it might be better to do something like:
1) For both the properties file and the user mapping file, break them up into individual options, then build the file contents from those options.
2) Allow specifying passwords (and maybe usernames) by paths to files (`types.str`, not literal `path`s, to avoid inclusion in the store), and substitute the given file contents into place in the properties/mappings file at runtime with a `preStart` script on the `guacd` service.

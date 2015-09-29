From: "aespinosa" <aespinosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby: change the default gem download location
Date: Tue, 29 Sep 2015 08:35:20 +0000
Message-ID: <10129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10129
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triggers a massive rebuild of gem-based packages.

Using `${baseRemote}/gems/${name}-${version}.gem` will make the fetchers
work against private gem repositories like Sonatype Nexua and Geminabox.

Rubygems use this base location by default as written in
https://github.com/rubygems/rubygems/blob/master/lib/rubygems/remote_fetcher.rb#L173 .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10129
base-commit: 94eac9ccbdfe08c9cc02c4b8f6a07be757715a77

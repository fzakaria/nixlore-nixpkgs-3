From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugin specification for postgres service
Date: Tue, 03 Oct 2017 15:37:29 +0000
Message-ID: <21042.c333881859@nixpkgs.nixlore.dev>
In-Reply-To: <21042@nixpkgs.nixlore.dev>
References: <21042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21042#issuecomment-333881859
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just accidentally tested what happens when the postgis plugin is used with an incompatible postgres version; it does not work. My mistake was that I forgot the override:
<pre>
        extraPlugins = [ pkgs.postgis.v_1_2_3 ];
</pre>
instead of
<pre>
        extraPlugins = [ (pkgs.postgis.override {postgresql = ...}).v_1_2_3 ];
</pre>
I think with the current module it's too easy to make this mistake. There are no type errors, warnings or anything else.

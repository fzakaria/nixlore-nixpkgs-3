From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx: Support both HTTP and HTTPS in a single virtualHost
Date: Fri, 05 May 2017 13:36:49 +0000
Message-ID: <25533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25533
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nginx module currently only has a single listenString in each record, which means that if you enableSSL, you disable HTTP.  So if you want both, you have to have two nearly-identical records (not the end of the world, but ugly.)

I think that for most uses, forceSSL is the better option, but there are some cases (e.g., my single-page site willcaltrainsucktoday.com) where it seems silly to add another round trip by forcing a redirect to HTTPS.

This also applies to apache-httpd, and presumably any other web servers in NixOS.

I also found it extremely confusing that enableSSL *disables* non-SSL; that option seems misnamed and poorly documented: "Whether to enable SSL (https) support." does not imply to me that it disables http.

(Incidentally, I'd also like to see multiple hostnames in a single vhost; e.g., willcaltrainsucktoday.com and www.willcaltrainsucktoday.com.  But that's less annoying to me, and a more complicated question, especially when SSL gets involved, so I'll defer that for later.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25533

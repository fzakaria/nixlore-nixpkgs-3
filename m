From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Tue, 17 Jul 2018 13:54:15 +0000
Message-ID: <42940.c405590186@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-405590186
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil there's a FAQ entry about that on the notmuch website: https://notmuchmail.org/faq/#index12h2

> ### >T150-tagging.sh is failing with Xapian 1.4.6
> This is (probably) a bug in this point release of Xapian, should be fixed in 1.4.7.  Try reverting Xapian commit 093999529acc2f86900d91fed0c7f7af301ab94a, e.g. with the following patch.
```diff
index 80e578b85..a47f14a68 100644
--- a/xapian-core/backends/glass/glass_postlist.cc
+++ b/xapian-core/backends/glass/glass_postlist.cc
@@ -759,7 +759,7 @@ GlassPostList::open_nearby_postlist(const std::string & term,
(void)need_pos;
if (term</em>.empty())
RETURN(NULL);
-    if (!this_db.get() || this_db->postlist_table.is_modified())
+    if (!this_db.get() || this_db->postlist_table.is_writable())
RETURN(NULL);
RETURN(new GlassPostList(this_db, term_, cursor->clone()));
}
```

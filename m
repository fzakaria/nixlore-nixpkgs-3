From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: procps fails to build on Darwin
Date: Sat, 12 Apr 2014 17:21:28 +0000
Message-ID: <2227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2227
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from pwcache.c:30:0:
pwcache.h:12:14: error: conflicting types for 'user_from_uid'
 extern char *user_from_uid(uid_t uid);
              ^
In file included from pwcache.c:28:0:
/usr/include/pwd.h:113:9: note: previous declaration of 'user_from_uid' was here
 char   *user_from_uid(uid_t, int);
         ^
In file included from pwcache.c:31:0:
/usr/include/grp.h:78:7: error: conflicting types for 'group_from_gid'
 char *group_from_gid(gid_t, int);
       ^
In file included from pwcache.c:30:0:
pwcache.h:13:14: note: previous declaration of 'group_from_gid' was here
 extern char *group_from_gid(gid_t gid);
              ^
pwcache.c:44:7: error: conflicting types for 'user_from_uid'
 char *user_from_uid(uid_t uid) {
       ^
In file included from pwcache.c:28:0:
/usr/include/pwd.h:113:9: note: previous declaration of 'user_from_uid' was here
 char   *user_from_uid(uid_t, int);
         ^
make[2]: *** [pwcache.lo] Error 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2227

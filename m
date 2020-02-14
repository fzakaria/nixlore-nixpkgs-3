From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit should use the gcc it was compiled with
Date: Fri, 14 Feb 2020 18:44:31 +0000
Message-ID: <78921.c586418271@nixpkgs.nixlore.dev>
In-Reply-To: <78921@nixpkgs.nixlore.dev>
References: <78921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78921#issuecomment-586418271
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easier way to trigger this bug on my Linux box:
```
mkdir -p BUG
cd BUG
cat > foo.scm <<'EOF'
(display "hello world") (newline)
EOF
# Should work:
gsc foo.scm

cat > gcc <<'EOF'
#!/bin/sh
echo '@#%!*#@)(*^)@($^!#$@!$%@#$^'
exit 42
EOF
chmod a+x gcc
# should fail:
PATH=$PWD:$PATH gsc foo.scm
```

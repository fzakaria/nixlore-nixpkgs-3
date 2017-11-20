From: "BlessJah" <BlessJah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Mon, 20 Nov 2017 20:15:18 +0000
Message-ID: <23018.c345817791@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-345817791
X-GitHub-Login: BlessJah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Apple fixed that around MacOS 10.12. Could someone test on 10.11:
```
cat > definitely_a_bash.sh <<EOF
#!/usr/bin/env bash
echo "Called with \$*"
bash "\${@}"
EOF

cat > script.sh <<EOF
#!./definitely_a_bash.sh
echo 'Hello world!'
EOF

chmod +x script.sh definitely_a_bash.sh
./script.sh
```

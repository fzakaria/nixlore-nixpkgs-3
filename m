From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] Dead packages (Round 1)
Date: Fri, 04 Nov 2016 02:11:32 +0000
Message-ID: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was wondering about files that had not been touched for a long time and I came across a bunch of packages that are entirely broken.
Most of them cannot even be updated because their sources no longer exist.
Some of these packages I have been able to update.

If you object to the removal of any of these packages, let me know.

Edit: For those wondering, this is how I am finding old files (Is there a better way?)

```bash
git ls-tree -r --name-only HEAD | while read filename; do  
  echo "$(git log -1 --format="%at | %h | %an | %ad |" -- $filename) $filename" >> files.txt
done
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20142
base-commit: 5ee9bab301d4f01366577d081cf1e332dba65ba6

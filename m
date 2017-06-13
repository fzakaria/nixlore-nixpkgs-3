From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Tue, 13 Jun 2017 13:56:18 +0000
Message-ID: <25205.c308123954@nixpkgs.nixlore.dev>
In-Reply-To: <25205@nixpkgs.nixlore.dev>
References: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205#issuecomment-308123954
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch reduces parse time to 12 seconds. I'm going to see if it can be improved even further:
```patch
     local s="$1"
     local state=0
     local arg=''
+    local len="${#s}"
 
-    for (( i=0; i<${#s}; i++ )); do
+    for (( i=0; i<$len; i++ )); do
         local c="${s:$i:1}"
         local cls=1
         case "$c" in
```

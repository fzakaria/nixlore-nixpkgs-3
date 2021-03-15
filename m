From: "bhpdt" <bhpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Mon, 15 Mar 2021 18:23:21 +0000
Message-ID: <48462.c799645930@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-799645930
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies @adrian-gierakowski if you've been hacking away on this locally, but we've actually implemented a solution to this issue a week ago (without seeing this issue, somehow). 

We had the same problem as the OP: an enormous final layer with essentially all the dependencies, and a tiny change to the application has to re-ship that big layer.  We see three potential heuristics when the number of packages exceeds the layers:

1. Prefer the lowest dependencies (current behavior).  This maximizes sharing of packages like glibc across different applications.
2. Prefer the highest dependencies.  This minimizes the diffs to upload/download between iterative releases of the same application.
3. Use some domain specific knowledge to group more intelligently.  (*)

We have implemented (1) and (2) as selectable out-of-the-box algorithms in `buildLayeredImage`, and provided a hook for users to implement (3) relatively easily.  Let us know what you think!

In our case, switching from (1) to (2) reduced cycle iteration times in kubernetes by more than a full order of magnitude.  

----

(*) Another thing we tried, mentioned above, was to split evenly. For example, with 500 pkgs and 100 layers, put 5 pkgs in each layer; but upon further consideration this does not have the cross-app sharing properties of (1), and is just less efficient than (2) for one app, so we scrapped it.

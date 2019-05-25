From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: update to 2.1
Date: Sat, 25 May 2019 05:40:10 +0000
Message-ID: <61996.r241991089@nixpkgs.nixlore.dev>
In-Reply-To: <61996@nixpkgs.nixlore.dev>
References: <61996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61996#pullrequestreview-241991089
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works. Man page still works.
```
struct group_info *groups_alloc(int gidsetsize)
{
        struct group_info *gi;
        unsigned int len;

        len = sizeof(struct group_info) + sizeof(kgid_t) * gidsetsize;
        gi = kmalloc(len, GFP_KERNEL_ACCOUNT|__GFP_NOWARN|__GFP_NORETRY);
        if (!gi)
                gi = __vmalloc(len, GFP_KERNEL_ACCOUNT, PAGE_KERNEL);
        if (!gi)
                return NULL;

        atomic_set(&gi->usage, 1);
        gi->ngroups = gidsetsize;
        return gi;
}

EXPORT_SYMBOL(groups_alloc);

void groups_free(struct group_info *group_info)
{
        kvfree(group
```

Reviewed-by: tomberek <tomberek@users.noreply.github.com>

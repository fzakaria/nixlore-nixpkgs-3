From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra.nixos.org's webserver is struggling
Date: Tue, 11 Feb 2020 14:37:51 +0000
Message-ID: <79834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79834
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This morning a change merged in to Hydra and was deployed to hydra.nixos.org, it added a new ID to the `jobsets` table, and a foreign key to the `jobs` and `builds` table. Unfortunately it seems to have broken (made very slow) other important queries on hydra.nixos.org's webserver. Builds are working just fine.

```
Feb 11 15:27:23 haumea b8fdv2wij678wdbj4qmhsw1185k86gv3-unit-script-postgresql-start[11412]: 2020-02-11 14:27:23.941 GMT [4908] LOG:  duration: 23
922.719 ms  execute dbdpg_p19202_5:

EXPLAIN ANALYZE SELECT
    me.id, me.finished, me.timestamp, me.stoptime, me.project,
    me.jobset, me.job, me.nixname, me.system, me.buildstatus,
    me.releasename
FROM builds me
WHERE (
  (
    me.finished = 1
    AND me.job = 'tested'
    AND me.jobset_id = 362
  )
)
ORDER BY id DESC
LIMIT 1;
```

```
 Limit  (cost=1000.71..309800.05 rows=1 width=127) (actual time=16187.929..16188.018 rows=1 loops=1)
   ->  Gather Merge  (cost=1000.71..42306510.69 rows=137 width=127) (actual time=16187.928..16188.017 rows=1 loops=1)
         Workers Planned: 8
         Workers Launched: 6
         ->  Parallel Index Scan using indexbuildsonfinishedid on builds me  (cost=0.57..42305493.64 rows=17 width=127) (actual time=7114.294..7114.294 rows=1 loops=7)
               Index Cond: (finished = 1)
               Filter: ((job = 'tested'::text) AND (jobset_id = 362))
               Rows Removed by Filter: 406995
 Planning Time: 9.358 ms
 Execution Time: 16188.082 ms
(10 rows)
```

I'm taking a look in to this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79834

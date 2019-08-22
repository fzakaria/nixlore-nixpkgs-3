From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Thu, 22 Aug 2019 01:53:23 +0000
Message-ID: <67113.c523714079@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-523714079
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hrm. My laptop (skylake) (i7-6820HQ) running `19.09.git.51186de` *does* turbo to what ark.intel.com says it should (3.6GHz). Under a single threaded load:

         | Nehalem                   || Mperf              || Idle_Stats                                                   
     CPU| C3   | C6   | PC3  | PC6   || C0   | Cx   | Freq  || POLL | C1   | C1E  | C3   | C6   | C7s  | C8   | C9   | C10   
       0|  0.00|  0.00|  0.00|  0.00|| 98.31|  1.69|  3603||  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00|  0.00
       4|  0.00|  0.00|  0.00|  0.00||  0.05| 99.95|  3182||  0.00|  0.00|  0.00|  0.00|  0.57|  0.00|  0.70|  0.00| 98.62
       1|  0.01|  1.18|  0.00|  0.00||  0.18| 99.82|  3001||  0.00|  0.00|  0.01|  0.00|  0.00|  0.00|  3.28|  0.53| 95.91
       5|  0.01|  1.18|  0.00|  0.00||  0.18| 99.82|  2988||  0.00|  0.01|  0.00|  0.00|  1.24|  0.00|  2.57|  0.00| 95.93
       2|  0.00|  1.89|  0.00|  0.00||  0.22| 99.78|  2980||  0.00|  0.23|  0.08|  0.00|  1.69|  0.00|  1.78|  0.00| 95.87
       6|  0.00|  1.89|  0.00|  0.00||  0.10| 99.90|  3070||  0.00|  0.00|  0.00|  0.00|  0.29|  0.00|  0.79|  0.74| 98.01
       3|  0.03|  0.13|  0.00|  0.00||  0.02| 99.98|  2770||  0.00|  0.00|  0.00|  0.00|  0.15|  0.00|  0.00|  0.00| 99.77
       7|  0.03|  0.13|  0.00|  0.00||  0.18| 99.82|  3103||  0.00|  0.00|  0.00|  0.04|  0.00|  0.00|  0.00|  0.00| 99.69
... might the kernel config require some tuning?

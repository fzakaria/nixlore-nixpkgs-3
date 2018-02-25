From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: does not have a valid signature for path
Date: Sun, 25 Feb 2018 00:49:14 +0000
Message-ID: <35509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35509
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello, I have a complex situation where I defined an environment that contains the applications that I need for one of my experiments.
The env can be found here: https://gitlab.inria.fr/adfaure/myPkgs/blob/master/envs/exp.nix

I run a job on a cluster, and I want to deploy my environment. So I use the following script:
```bash
  #!/bin/bash 
   
  # This scrit can be use to install 
  # a package or an environment into 
  # every nodes of a job reserved by 
  # oar. each node must have nix installed. 
   
  set -eu 
   
  # Set the function that create the master 
  function run_master() { 
   local  __resultvar=$1 
   MASTER=$2 
   ENVNAME=$3 
   # For the moment lets say that 
   # the master is clear 
   oarsh $MASTER "nix-env -iA $ENVNAME -f $PKGS" 
   
   # Run the server in bg 
   PID_=`oarsh $MASTER 'nohup nix-serve -p 8080 > /dev/null 2> /dev/null < /dev/null  & echo $!'` 
   local pid=${PID_} 
   # I found it here: http://www.linuxjournal.com/content/return-values-bash-functions 
   eval $__resultvar="'$pid'" 
  } 
  
  JOBID=${OAR_JOB_ID}
  ENVNAME=$1
  # All nodes have access to this folder thanks to nfs
  PKGS="/home/afaure/myPkgs"
  
  # We use oarprint to get the list
  # of node allocated for the current job
  # https://superuser.com/a/121628
  NODES=(`oarprint host -P host -F '%'`)
  # The three following lines extract
  # the first element form the array
  set -- $NODES
  MASTER=$1
  
  # Launch the master
  # MPID is a result var
  run_master MPID $MASTER $ENVNAME
  echo Select a master:$MASTER, pid is:${MPID}
  
  # Get the list of slaves
  SLAVES="${NODES[@]:1}" # removed the 1st parameter
  echo "slaves:$SLAVES"
  
  # https://stackoverflow.com/a/26240420
  pids=""
  for NODE in ${SLAVES}; do
    (
      echo "install ${NODE}"
      set -x
     oarsh ${NODE} "nix-env -iA ${ENVNAME} -f ${PKGS} \
     --option extra-binary-caches http://${MASTER}:8080"
      set +x
    )&  
    pids="$pids $!"
  done
  
  for pid in $pids; do
    wait $pid
  done
  
  # Properly kill the binary server
  oarsh $MASTER kill ${MPID}
  #TODO: Check return code
```
This script, get the host on which I need to install my environment.
And to be able to build only one time, I decided to use the feature `extra-binary-cache`.
While it is working well for the first node, that builds the environment once. When it comes to
build install the env on all the nodes, I obtain the error: does not have a valid signature for the path
```
warning: substituter 'http://sagittaire-24.fr:8080' does not have a valid signature for path '/nix/store/
l4sqgs3b93vhc6g5j6l73p3z95978dzd-expEnv'
error: build of '/nix/store/5wf36zwqhrv864zadd8j9pg8cqv5z8k3-expEnv.drv' failed
these paths will be fetched (0.00 MiB download, 7.84 MiB unpacked):
  /nix/store/406jgxhlzk116slns96fb39gr3xj5v1z-simgrid-batsim
  /nix/store/5bq476crqcvg6lk8p50w1ncrhaj2iw3g-batsim
  /nix/store/7lr9sd158q9mkbawkv03clm8agqahykw-polys-1.0.0
  /nix/store/l4sqgs3b93vhc6g5j6l73p3z95978dzd-expEnv
warning: substituter 'http://sagittaire-24.fr:8080' does not have a valid signature for path '/nix/store/
l4sqgs3b93vhc6g5j6l73p3z95978dzd-expEnv'
error: build of '/nix/store/5wf36zwqhrv864zadd8j9pg8cqv5z8k3-expEnv.drv' failed 
```
Since the env is build from the exact same package, I don't understand what makes the build failed. Moreover, if I manually connect to one of the nodes with ssh and build the env in place it will work.

I hope, my issu is relevant at this place. Any help or advice would be much appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35509

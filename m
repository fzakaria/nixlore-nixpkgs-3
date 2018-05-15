From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Tue, 15 May 2018 05:47:09 +0000
Message-ID: <39482.c389050006@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-389050006
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I unfortunately did.
The good news is that mostly everything seems to work, the bad news is for some reason when gulp'ing the gulpfile.js, it gives this error that I can't seem to correct.
```
[05:43:14] TypeError: pna.nextTick is not a function
    at GlobStream.Readable.on (/nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/readable-stream/lib/_stream_readable.js:752:13)
    at OrderedStreams.addStream (/nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/ordered-read-streams/index.js:33:10)
    at /nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/ordered-read-streams/index.js:91:7
    at Array.forEach (native)
    at new OrderedStreams (/nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/ordered-read-streams/index.js:87:11)
    at globStream (/nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/glob-stream/index.js:70:19)
    at Gulp.src (/nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/vinyl-fs/lib/src/index.js:24:5)
    at buildClient (/build/meguca-e9d2a8f/gulpfile.js:103:14)
    at gulp.task (/build/meguca-e9d2a8f/gulpfile.js:73:3)
    at taskWrapper (/nix/store/9461qgfwmz9phx46ayvp199i824vb935-node-gulp-4.0.0/lib/node_modules/gulp/node_modules/undertaker/lib/set-task.js:13:15)
[05:43:14] 'default' errored after 7.1 ms
builder for '/nix/store/sb3w9irzsfvm35pa1v460z1m5scp5v58-meguca-unstable-2018-05-14.drv' failed with exit code 1
error: build of '/nix/store/sb3w9irzsfvm35pa1v460z1m5scp5v58-meguca-unstable-2018-05-14.drv' failed
```

The only other [issue](https://github.com/archiverjs/node-archiver/issues/315) with this error says to update `readable-stream`, which I attempted but it made no difference. The only other thing I imagine it could be is the nodejs version not matching up somehow.
At this point, this is a little beyond me, I'm not sure how to proceed.
